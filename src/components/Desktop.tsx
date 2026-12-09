import { List, TaskBar } from '@react95/core';

const Desktop = ({
	socials,
}: { socials: { id: number; name: string; url: string }[] }) => (
	<TaskBar
		list={
			<List>
				{socials.map((social) => (
					<a href={social.url} key={social.id}>
						<List.Item>{social.name}</List.Item>
					</a>
				))}
			</List>
		}
	/>
);

export { Desktop };
